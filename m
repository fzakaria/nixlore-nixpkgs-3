From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linode Longview package and module
Date: Wed, 18 Nov 2015 10:06:45 +0000
Message-ID: <10773.c157664560@nixpkgs.nixlore.dev>
In-Reply-To: <10773@nixpkgs.nixlore.dev>
References: <10773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10773#issuecomment-157664560
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl, no in general there is no good solution for storing secrets in the nix store. The best thing currently is if the service can read secrets from a run time file path. Then the nix user can choose to either build the secret into the store or to put the secret outside the store and deploy it through some other means than a nix closure. But if your service needs the secrets inside a configuration file, with no possibility to refer to an external file, it gets trickier. You could implement an activation script that generates the config file when the service start, or you can simply ignore the problem and document the fact that people should not use the service if they have secrets they care about.
