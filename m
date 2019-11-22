From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP python27Packages.cherrypy: fix build
Date: Fri, 22 Nov 2019 16:25:48 +0000
Message-ID: <73922.c557598748@nixpkgs.nixlore.dev>
In-Reply-To: <73922@nixpkgs.nixlore.dev>
References: <73922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73922#issuecomment-557598748
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like maybe the world has just moved on...
`black` requires python3.6 (brought in via `portend`), which is fixable by only including `pytest-black` for newer versions, but also `webtest` fails due to `pastedeploy` not working for 2.7 anymore. 

@FRidh: I think it might be worth considering to just ditch cherrypy for 2.7 alltogether, as 2.7 will be EOL by the time of next release.
