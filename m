From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyChromecast: 2.3.0 -> 2.4.0
Date: Mon, 21 Jan 2019 04:52:48 +0000
Message-ID: <54361.c455947989@nixpkgs.nixlore.dev>
In-Reply-To: <54361@nixpkgs.nixlore.dev>
References: <54361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54361#issuecomment-455947989
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed commit making these changes, thanks!

(and sorry for being lazy about such cleanup initially :3)

Only caveat is commit is updated to have different capitalization,
in order to match the attribute name which I think was intended anyway.

Perhaps it doesn't "matter" but would it make sense for this
to instead refer to `python3Packages.PyChromecast` since
it doesn't work with py2?

On Sun, 20 Jan 2019 02:31:04 -0800, Robert Schütz <notifications@github.com> wrote:
> dotlambda requested changes on this pull request.
>
> The commit message should be `pythonPackages.pychromecast: 2.3.0 -> 2.4.0`
>
> >
>  buildPythonPackage rec {
>    pname = "PyChromecast";
> -  version = "2.3.0";
> +  version = "2.4.0";
>    name = pname + "-" + version;
>
> Remove this line.
>
> >
>  buildPythonPackage rec {
>    pname = "PyChromecast";
> -  version = "2.3.0";
> +  version = "2.4.0";
>    name = pname + "-" + version;
>
>    src = fetchurl {
>
> `fetchPypi`
>
> >    };
>
> +  disabled = !isPy3k;
> +
>    propagatedBuildInputs = [ requests six zeroconf protobuf casttube ];
>
> `six` is no longer required since https://github.com/balloob/pychromecast/commit/c15d23ee5d725eb5fb45dbbaa0593a9389c8ab38
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/54361#pullrequestreview-194386713Non-text part: text/html
