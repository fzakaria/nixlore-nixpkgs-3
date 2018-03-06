From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 06 Mar 2018 17:43:58 +0000
Message-ID: <33132.c370866080@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-370866080
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could create a rtmidi3 package so we'll be on the safe side, and can merge this pull-request.

Yes I think that is the best solution. I think newer major versions of `rtmidi` and `rtaudio` are not backwards compatible with older versions. Hence, if you update these libraries, you break all projects that still depend on these older major versions. Making the new versions of these libraries available while defaulting to the existing version is the best way to go.
