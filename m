From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: init at 1.2.0.1
Date: Fri, 25 Sep 2015 19:14:22 +0000
Message-ID: <10064.c143326377@nixpkgs.nixlore.dev>
In-Reply-To: <10064@nixpkgs.nixlore.dev>
References: <10064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10064#issuecomment-143326377
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Just checked the travis build. It looks like you're `fetchzip`ing a tarball. Switching to `fetchurl` should fix the error.

P.S Sorry about the comment about non-fixed derivation, I thought I saw a meteor invocation to finalize the installation after setting up $HOME stuff which would run that danger.
