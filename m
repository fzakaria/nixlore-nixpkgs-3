From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: fix gsutil startup crash
Date: Thu, 13 Feb 2020 18:19:03 +0000
Message-ID: <80010.rc379035472@nixpkgs.nixlore.dev>
In-Reply-To: <80010.patch.0c403efde9a5@nixpkgs.nixlore.dev>
References: <80010@nixpkgs.nixlore.dev> <80010.patch.0c403efde9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80010#discussion_r379035472
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/gsutil-disable-updates.patch b/pkgs/tools/admin/google-cloud-sdk/gsutil-disable-updates.patch
> @@ -0,0 +1,147 @@
> [...]
> +-      print('\n'.join(
> +-          textwrap.wrap(
> +-              'Update was successful. Exiting with code 1 as the original command '
> +-              'issued prior to the update was not executed and should be re-run.'
> +-          )))
> +     return return_code
> +-
> +-  def MaybeCheckForAndOfferSoftwareUpdate(self, command_name, debug):

Can we just patch in an early `return false` here?

I assume this would cause way less friction on future package bumps.
