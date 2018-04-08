From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] [wip] codesigning on Darwin
Date: Sun, 08 Apr 2018 23:55:23 +0000
Message-ID: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start on my quest to get codesign working on macOS. In the end this should close #37838, #18420, #17406 and maybe #15889 and #36223 (lots of other gatekeeper issues especially with jamf and other AVs).

The main thing is packaging "security_systemkeychain" which contains the source for codesign. There is some difficulty here in how Apple has left out a few important packages. We can kind of hack through it with @samdmarshall's OSXPrivateSDK. Probably can't/shouldn't redistribute "codesign" but hopefully still usable in "nativeBuildInputs".

Eventually, I want Hydra to start signing binaries for certain executables. Some that are definitely needed: (it might be useful for others too)
```
- git (for use with credentials-osxkeychain)
- gdb
- darwin.dtrace
- lldb
```
For this to work we will need to run codesign on certain binaries probably in a setup-hook. This is the man for codesign:
```
codesign -s identity [-i identifier] [-r requirements] [-fv] [path ...]
```
We will need an "identity" provided as a config option to Nixpkgs (default to "$CODE_SIGN_IDENTITY"). I'm not sure how we would get the identities on the Hydra machines but I think it would be useful for lots of users (although this would obviously break reproducibility).

To use this right now follow the steps 1-9 here https://gist.github.com/hlissner/898b7dfc0a3b63824a70e15cd0180154 giving the certificate the name "nixpkgs". Now you can use ```darwin.gdb``` and ```darwin.lldb```.

## Usage

You can start using this right now. Configuration is a little tricky so I will take a step by step approach.

1. Open Keychain Access
2. File -> New Keychain....
3. Save keychain in your home directory with the name "nixpkgs".
4. Choose a password that you are okay with leaving plaintext.
5. In the menu, open Keychain Access > Certificate Assistant > Create a certificate
6. Enter name "nixpkgs", Identity type "self-signed root" and Certificate type "Code signing". (Also check "Let me override defaults")
7. Click continue until the "Specify a Location for the Certificate" opens. Select the "nixpkgs" keychain from the drop down.
8. Find the created certificate and right click "Get Info".
9. Under "Trust" select "Always Trust" (this part is optional)
10. Add the following to the file at "$HOME/.config/nixpkgs/config.nix":
```
{
  keychain = {
    file = /Users/<USER>/nixpkgs.keychain;
    identity = "nixpkgs";
    password = "<PASSWORD>";
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38624
base-commit: 1034aa8e9cb88dc21e5ab646f2e72a45a9294038
