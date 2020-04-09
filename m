From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.1.0 -> 4.1.1
Date: Thu, 09 Apr 2020 16:37:19 +0000
Message-ID: <84823.rc406332471@nixpkgs.nixlore.dev>
In-Reply-To: <84823.patch.8eefb7ce147b@nixpkgs.nixlore.dev>
References: <84823@nixpkgs.nixlore.dev> <84823.patch.8eefb7ce147b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84823#discussion_r406332471
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
> @@ -124,6 +152,8 @@
>    };
>    capybara = {
>      dependencies = ["addressable" "mini_mime" "nokogiri" "rack" "rack-test" "regexp_parser" "xpath"];
> +    groups = ["test"];

@manveru up until this point I have been using `bundix` from NixOS `18.09` because `bundix` past that point added `groups` to `gemset.nix`. Mostly because I've been lazy I haven't dug into how to fix this...

I'll be forced to use a newer `bundix` now, as we discussed over IRC. This is a good thing... but I'm wondering if you have any insight into how I can fix the current error I'm getting here:

https://logs.nix.ci/?key=nixos/nixpkgs.84823&attempt_id=21b0f328-2508-4399-8376-b725c7c03c3c
```
machine# [   18.110780] flgad10fxwl3fxvcndgc5cd1x4f3iz6j-unit-script-redmine-pre-start[868]: Bundler::GemNotFound: Could not find capybara-3.25.0 in any of the sources
```
