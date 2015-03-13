From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Better error reporting for androidenv when changing abiVersion
Date: Fri, 13 Mar 2015 12:08:42 +0000
Message-ID: <6783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6783
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm recording this as an issue in case anyone else hits this. Using 

``` nix
androidenv.emulateApp {
  name = "TomApp";
  app = theapp;
  platformVersion = "19";
  useGoogleAPIs = false;
  package = "com.example.tomapp";
  activity = ".MainActivity";

  enableGPU = true;
  abiVersion = "x86";

  avdHomeDir = "/tmp/.app";
}
```

works fine. If you now change the `abiVersion` though you will get 

> emulator: ERROR: This AVD's configuration is missing a kernel file!!

The reason is that the emulator wrote `/tmp/.app/.android/avd/device.avd/config.ini` with the x86 ABI version and runs the emulator as x86 but the SDK environment built contains the system image for a different ABI. The fix is to move to a new `avdHomeDir`.

I'm not sure how to detect this but a better error message or a Google result would have saved me two hours or so :)

Maybe for @svanderburg?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6783
