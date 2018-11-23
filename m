From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Fri, 23 Nov 2018 02:48:49 +0000
Message-ID: <50881.c441146586@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-441146586
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those should be okay to use still. There was an issue in the disallowedReferences logic that means you really can’t use it on propagated inputs. All propagated inputs end up in the nix-support directory due to how the propagation logic works. Eventually i would like to handle propagation in Nix eval but it’s not a huge prio.
