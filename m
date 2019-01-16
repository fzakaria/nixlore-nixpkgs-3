From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers.sumologic: init at 0.2.1
Date: Wed, 16 Jan 2019 08:57:52 +0000
Message-ID: <50047.c454701710@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047#issuecomment-454701710
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephengroat Hmm, something seems fishy. If I create the following file in an empty directory:

```
provider "sumologic" {}
```

And try: `nix-shell -p 'terraform.withPlugins (p: [p.sumologic])' --command "terraform init"`

I get the following:

```
Initializing provider plugins...

Missing required providers.

The following provider constraints are not met by the currently-installed
provider plugins:

* sumologic (any version)
```

Any idea why? Testing the same thing with eg. the nixos provider works just fine.
