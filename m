From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Remove initialization of exported functions.
Date: Mon, 29 Sep 2014 10:41:53 +0000
Message-ID: <4316.c57143633@nixpkgs.nixlore.dev>
In-Reply-To: <4316@nixpkgs.nixlore.dev>
References: <4316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4316#issuecomment-57143633
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative is to implement a feature by which all bash functions are prefixed with BASH_FUNC_. This should mitigate all shellshock vulnerabilities, as where the attacker can control environment variable names, they will generally already have the ability to manipulate code to a significant extent (LD_PRELOAD, etc) outside of bash.

This is already available as [upstream patch number 50](http://ftp.gnu.org/gnu/bash/bash-4.2-patches/bash42-050). (CVE-2014-1769 is fixed by patch 49, if people want to update that as well at the same time.)
