From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Fri, 17 Jan 2020 17:09:02 +0000
Message-ID: <41000.c575713669@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-575713669
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden so have you managed to make netrc work using `NIX_CURL_FLAGS` and `extra-sandbox-paths`? I'm on MacOS. 

I've created netrc file with creds at:
```
/Users/my-name/.netrc
```

added
```
extra-sandbox-paths = /Users/my-name/.netrc
```

to `/etc/nix/nix.conf`

but when I call:
 ```
env NIX_CURL_FLAGS=--netrc-file=/Users/my-name/.netrc nix-prefetch-git https://github.com/my-user/my-private-repo
```

I still get asked for user name and password

any pointers? 

Btw. theres doesn't seem to be `/Library/LaunchDaemons/org.nixos.nix-daemon.plist` on my system
