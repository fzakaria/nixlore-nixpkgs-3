From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Thu, 27 Feb 2020 15:01:45 +0000
Message-ID: <76420.c592009420@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-592009420
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for working on this!
> 
> I'm able to get flutter to run, including correctly working `flutter run` for a simple project as well as `flutter pub` calls. However, I can't get flutter to play nice with android-studio. I set the path to dart sdk and flutter as described above, but `Tools -> Flutter -> Flutter Doctor` gives me this output:
> 
> ```
> /nix/store/64jac0yg690i5w5nsk7fnjsgjqvipq04-flutter-stable-1.12.13+hotfix.5-unwrapped/bin/flutter doctor --verbose
> Process finished with exit code 139
> ```
> 
> Running `flutter doctor` with this exact binary from the command line works just fine, and looks like it's also using android-studio's JRE.

hey @Valodim,

had the same problem with the hotfix8 version and was able to resolve it by updating my system...

Some further checks:
- `which flutter` is producing the same output as android-studio?
- did you start android-studio from within the nix-shell? I saw android-studio messing up (mainly with paths) resulting in strange behaviors and errors in android-studio (afaik that was also the reason @fdietze had some issues before)
- lastly: cleanup (`flutter clean`), update your system, maybe even cleanup and optimize your system (e.g. `nix-env --delete-generations 30d && nix-store --optimize`) and restart. This is due to same problems mentioned in the previous step.
