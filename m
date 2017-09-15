From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Fri, 15 Sep 2017 19:19:02 +0000
Message-ID: <29335.rc139230043@nixpkgs.nixlore.dev>
In-Reply-To: <29335.rc139208730@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev> <29335.rc139208730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#discussion_r139230043
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -12,11 +12,10 @@ mkChromiumDerivation (base: rec {
>    sandboxExecutableName = "__chromium-suid-sandbox";
>  
>    installPhase = ''
> -    mkdir -p "$libExecPath/swiftshader"
> +    mkdir -p "$libExecPath/chromium"

In my last build, I had shortened it to `mkdir -p "$libExecPath"`, and the `installPhase` broke due to that directory missing. I changed it to this version, `nix-shell`ed into the `--keep-failed` chromium build, ran `out=/tmp/out; sandbox=/tmp/sandbox eval "$configurePhase"; eval "$buildPhase"; eval "$installPhase"; fixupPhase` and got, what looked like a good build in `/tmp/out`. I'm re-running build now, at `[21185/27987]` to verify. I'll probably check back tomorrow.
