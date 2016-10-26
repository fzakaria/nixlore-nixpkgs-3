From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cjdns module enhancments
Date: Wed, 26 Oct 2016 02:23:02 +0000
Message-ID: <19875.c256232548@nixpkgs.nixlore.dev>
In-Reply-To: <19875@nixpkgs.nixlore.dev>
References: <19875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19875#issuecomment-256232548
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do we need bash for? 
The change from `if cfg != ""` to `if cfg != []` might overwrite the config for someone who explicitly set `cfg = ""`..
We could guard this case with an `assert cfg != ""` somewhere, but I'm not sure if it's needed.
