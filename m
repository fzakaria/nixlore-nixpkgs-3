From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Thu, 27 Sep 2018 13:37:54 +0000
Message-ID: <47407.rc220925807@nixpkgs.nixlore.dev>
In-Reply-To: <47407.patch.ef64786cda06@nixpkgs.nixlore.dev>
References: <47407@nixpkgs.nixlore.dev> <47407.patch.ef64786cda06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47407#discussion_r220925807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/providers/providers.txt b/pkgs/applications/networking/cluster/terraform/providers/providers.txt
> @@ -0,0 +1,13 @@
> [...]
> +# The accepted format (double escape all grep expresssions):
> +#  <organisation>         [grep-expression] [grep-v-expression]  - include all repositories in the organisation.
> +#                                                                   grep-expression:   filter repo matching the expression
> +#                                                                   grep-v-expression: filter repo not matching the expression
> +#  <organisation>/<repo>                                         - include only the named repository.
> +
> +# include all terraform-providers
> +terraform-providers terraform-provider- terraform-provider-azure-classic\\|terraform-provider-scaffolding

Looks good, but you also need to filter out: terraform-provider-google-beta

```
*** terraform-provider-google-beta ***
fetching https://api.github.com/repos/terraform-providers/terraform-provider-google-beta/git/refs/tags?per_page=100
##O#- #
curl: (22) The requested URL returned error: 404 Not Found
The curl command has failed. Attempt 1/30
```
