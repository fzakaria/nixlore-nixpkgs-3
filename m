From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Wed, 04 Jan 2017 10:48:33 +0000
Message-ID: <21636.c270343981@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#issuecomment-270343981
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Did you check whether tests are run for all packages with all interpreter versions?
>
> Is there a recommended non-manual way to do that?

I ran `nox-review pr 21636` and made a few changes relating to py3k where the packages were broken.

Everything appears okay except zope_configuration and the packages that depend on it because of #20791. Most relevant to this PR among packages affected by #20791 is WSME which depends on cherrypy which was updated.
