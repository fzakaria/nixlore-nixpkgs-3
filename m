From: "Rotsor" <Rotsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assertion failed in setuid-wrapper.c:34
Date: Fri, 30 Dec 2016 20:24:14 +0000
Message-ID: <18474.c269817865@nixpkgs.nixlore.dev>
In-Reply-To: <18474@nixpkgs.nixlore.dev>
References: <18474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18474#issuecomment-269817865
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error message means that the setuid wrapper binary is not in the directory where it's supposed to be.

One possible reason to have it be in the wrong directory is that pre a6670c1a0b8cda8235296900cff950f39f60cf4f activate script is broken if used in a post-that-commit environment. 

A workaround that seems to help is rm /var/setuid-wrappers; mkdir /var/setuid-wrappers and running the activate script again.
