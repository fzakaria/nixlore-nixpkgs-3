From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Wed, 11 Feb 2026 08:17:57 +0000
Message-ID: <445146.c3882965166@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#issuecomment-3882965166
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260211081757.SQtF4VuOV2nwRtFfyeKsh0m9OSq2CMjtZeCxSUuvjz0@z>

I rebased the PR on top of that PR and reworked the patch to instead allow setting the locale directory via an environment variable.

The patch has been included temporarily in this PR until it's merged upstream: https://github.com/systemd/systemd/pull/40635

If/when that patch gets merged then the fix will just be the `consoleEnv` patch and setting the two environment variables `SYSTEMD_KEYMAP_DIRECTORIES` and `SYSTEMD_LOCALE_DIR`.
