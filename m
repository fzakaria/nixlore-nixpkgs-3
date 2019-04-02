From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Tue, 02 Apr 2019 19:50:35 +0000
Message-ID: <42562.c479170223@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-479170223
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But with wrapping there are other issues:
- Every application using gdk_pixbuf (including indirectly) should generally be wrapped, and inevitably some will not be.
- Wrapping to set/change environment variables results in those variables also being set/changed in child processes, which is usually undesirable. This could particularly be an issue for programs that are or include a terminal emulator.
- For variables that contain a list, I think the current wrappers do not check if the variable already has the desired elements, so with additional child process executions the variable could get longer and longer with many instances of the same entry.
