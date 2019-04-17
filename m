From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Wed, 17 Apr 2019 02:13:13 +0000
Message-ID: <58173.c483910230@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-483910230
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for a new data point-- we also have `light` (which brillo forked)
which you may want to try.

On Wed, 17 Apr 2019 01:01:04 +0000 (UTC), Aaron Andersen <notifications@github.com> wrote:
> >     * I believe you are getting a permission denied as you don't have `services.udev.packages = [ brillo ];` in your `configuration.nix`. This should be set by the module but I don't know of a way to test modules without rebuilding my configuration off my local nixpkgs
>
> I installed the brillo module that you have here. I also tried bumping the version down to 1.4.3 and same error.
> ```
> brillo -A 0.5 -v 1
> !ERR: src/file.c:192    file_read():    fopen: No such file or directory: '/home/andersea/.cache/brillo/backlight.intel_backlight.mincap'
> !ERR: src/file.c:163    file_open():    open: Permission denied: '/sys/class/backlight/intel_backlight/brightness'
> !ERR: src/main.c:27     main(): Execution failed
> ```
>
> I feel like I'm doing something wrong?
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-483897216Non-text part: text/html
