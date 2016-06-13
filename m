From: "ianfarmer" <ianfarmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce4 logout not working
Date: Mon, 13 Jun 2016 01:07:58 +0000
Message-ID: <15474.c225471451@nixpkgs.nixlore.dev>
In-Reply-To: <15474@nixpkgs.nixlore.dev>
References: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474#issuecomment-225471451
X-GitHub-Login: ianfarmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this problem.

I am looking at the code for xfsm_manager_save_yourself_global in xfsm-manager.c and it looks to me like it relies on the existence of at least one client that needs to save. If there are no clients with state to save then nothing else happens and xfsm_manager_complete_saveyourself is never reached.

What am I missing? There must be some process that is always expected to be attached to the session manager but I don't know what it is or how I lost it.
