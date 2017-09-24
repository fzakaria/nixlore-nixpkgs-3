From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: expose control socket
Date: Sun, 24 Sep 2017 18:39:31 +0000
Message-ID: <28938.c331730095@nixpkgs.nixlore.dev>
In-Reply-To: <28938@nixpkgs.nixlore.dev>
References: <28938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28938#issuecomment-331730095
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the new lines are fine, but the line

     ${optint "ControlPort" (toString cfg.controlPort)}

was recently reverted back to

     ${optint "ControlPort" cfg.controlPort}

in master (it was a bug).

Can you please rebase on top of `master` again? (Another reason to hate
GitHub with its overly strict "security model")
