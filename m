From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: Use a different GDK_PIXBUF_MODULE_FILE environment variable on 32-bit and 64-bit systems.
Date: Sat, 04 May 2019 19:36:41 +0000
Message-ID: <60254.c489358773@nixpkgs.nixlore.dev>
In-Reply-To: <60254@nixpkgs.nixlore.dev>
References: <60254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60254#issuecomment-489358773
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > however the 32-bit program issue would still exist for any child processes of a wrapped program (e.g. if a terminal is a GTK app that is wrapped in this way), hence this pull request.
> 
> Would not the child process be wrapped too with platform-correct modules?

Certainly not all apps that use `gdk-pixbuf` are wrapped to set the variable. Until someone goes chasing all apps that are not and wrapping them, the issue still exists.

Anyway I am currently working on an idea to solve the problem of children inheriting variables set by wrappers, and it seems like there is a way with only minor modifications of programs. So I think we should just apply this as an immediate fix until we have a proper approach to such problems.
