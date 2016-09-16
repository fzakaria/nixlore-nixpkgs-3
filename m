From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Fri, 16 Sep 2016 09:20:49 +0000
Message-ID: <18390.c247556109@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-247556109
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how the dbus stuff works at the moment, but it might be that dbus (user session) is restarted when you update your system and the applet still has an invalid handle to the previous socket or something like that..
Can you try with #18382 ?
