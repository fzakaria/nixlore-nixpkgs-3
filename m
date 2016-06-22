From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override doesn't compose
Date: Wed, 22 Jun 2016 22:43:58 +0000
Message-ID: <16394.c227899792@nixpkgs.nixlore.dev>
In-Reply-To: <16394@nixpkgs.nixlore.dev>
References: <16394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16394#issuecomment-227899792
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the issue is a conflict between how .override normally works, and how the haskel packages are using it

normally, you have different arguments going to override, and want to keep the latest value of each, but haskel is putting everything into a single overrides argument
