From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Wed, 15 Apr 2020 13:03:15 +0000
Message-ID: <85293.c614026497@nixpkgs.nixlore.dev>
In-Reply-To: <85293@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#issuecomment-614026497
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try changing the `--max_old_space_size` argument on line `92` in `pkgs/applications/version-management/gitlab/default.nix`:

```sh
bundle exec rake webpack:compile RAILS_ENV=production NODE_ENV=production NODE_OPTIONS="--max_old_space_size=2048"
```
