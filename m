From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Tue, 25 Feb 2020 11:59:48 +0000
Message-ID: <36759.c590832296@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-590832296
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those using android-studio: Choose `flutterPkgs.flutter.unwrapped` as path for the `flutter sdk`. You can e.g. output it in the shell hook:
```nix
    shellHook=''
      echo -e "\e[0;32mWelcome to ${projectName} Development\e[m"
      echo -e "Path to the Flutter SDK to enter in android-studio:"
      echo -e "\e[0;34m${flutterPackages.flutter.unwrapped}\e[m"

      echo -e "It is advised to add \e[1;34mprograms.adb.enable = true;\e[m to your nix configuration"
      echo -e "Furthermore, add your user to the \e[1;34madbusers\e[m group."
    '';
```
