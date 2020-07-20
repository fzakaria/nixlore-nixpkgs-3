From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio needs a new maintainer
Date: Mon, 20 Jul 2020 14:47:42 +0000
Message-ID: <88071.c661086369@nixpkgs.nixlore.dev>
In-Reply-To: <88071@nixpkgs.nixlore.dev>
References: <88071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88071#issuecomment-661086369
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, that's great to hear :) Welcome to the community!

So basically you roughly have to do the following:
- Read https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches (and maybe other relevant chapters)
- Install a news reader and follow https://androidstudio.googleblog.com/feeds/posts/default to get notified of updates
- For each update (the first two steps could be automated, but I'm not sure if it's worth the effort as it'll probably be hacky):
  - Update `version` and `build` in `pkgs/applications/editors/android-studio/default.nix` based on the information [here](https://developer.android.com/studio) or [here](https://developer.android.com/preview).
  - Determine the new `sha256Hash` by executing e.g. `nix-prefetch-url -A androidStudioPackages.stable.unwrapped.src` and also update it in the file
  - Test that everything still works by launching Android Studio and building a (sample) project
    - This step is important and usually most of the work
  - Commit the changes and make a PR (you can ping/cc me if you want)
