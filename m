From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Tue, 27 Aug 2019 05:44:08 +0000
Message-ID: <67422.c525147404@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-525147404
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With notebook and jupyterlab we should separate the kernel from the
application, that is, you should simply be able to build it as an app and
then add a withPackages kernel. I recall this actually already being done.

On Mon, Aug 26, 2019, 17:54 Jon <notifications@github.com> wrote:

> @Infinisil <https://github.com/Infinisil> in applications, there's a lot
> more freedom to change python versions, because there's a good guarantee
> that that the python packages will be wrapped and isolated from other
> python packages. A common example is the aws-sam-cli package
> <https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/aws-sam-cli/default.nix>
> .
> However, I think your scope example is a lot more concise than the
> aws-sam-cli/override example :) 👍
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/67422?email_source=notifications&email_token=AAQHZ3ZNF3BQHRSJPV3I7IDQGP4DVA5CNFSM4IPH2SOKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD5EZPQY#issuecomment-524916675>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3YEO4B3KCOLPGAIDE3QGP4DVANCNFSM4IPH2SOA>
> .
>
