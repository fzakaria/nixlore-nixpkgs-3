From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: allow override of AuthorizedKeysFiles
Date: Wed, 30 Sep 2015 17:41:29 +0000
Message-ID: <10155.c144487223@nixpkgs.nixlore.dev>
In-Reply-To: <10155@nixpkgs.nixlore.dev>
References: <10155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10155#issuecomment-144487223
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does change behaviour. The current "default" value will get merged with values defined in other modules (because it has the same priority), while setting it as a real default causes it to be ignored if another module defines a value.
