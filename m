From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 7.4.2 -> 8.0.5
Date: Thu, 22 Oct 2015 13:19:08 +0000
Message-ID: <10535.c150221224@nixpkgs.nixlore.dev>
In-Reply-To: <10535@nixpkgs.nixlore.dev>
References: <10535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10535#issuecomment-150221224
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah. Should the migrations be applied in the service automatically ? Or should the users apply it themselves ? If applied by the service, I guess I could run the migration command `bundle exec rake db:migrate RAILS_ENV=production` in the preStart of the service. Would that work ?

Otherwise, I _think_ users can use `gitlab-runner rake db:migrate RAILS_ENV=production` (i'm not entirely sure what gitlab-runner is for).

Another problem for current 7.4.2 users is that the secret file is now required to be entirely made of UTF8 characters (no random binary, hence https://github.com/NixOS/nixpkgs/pull/10535/files#diff-a8187202c46aeec728e5b8818fdce3c8L250). If we want to fix this, we'll probably want to check if the secret contains only ASCII (for convenience) and if not, regenerate it. I'll need to check what the consequences of changing the secret is first though...
