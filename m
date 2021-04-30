From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: fix module munge.key permissions from 0700 -> 0400 readonly
Date: Fri, 30 Apr 2021 16:24:44 +0000
Message-ID: <54954.r649384073@nixpkgs.nixlore.dev>
In-Reply-To: <54954@nixpkgs.nixlore.dev>
References: <54954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54954#pullrequestreview-649384073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the service rather refuse to start if the password file has the wrong permissions? The way it is right now, this silently corrects the permissions of a potentially leaked password file.
