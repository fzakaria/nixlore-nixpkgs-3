From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does Qt 5 setup hook add all Qt modules to propagated user env packages?
Date: Tue, 26 Apr 2016 01:16:29 +0000
Message-ID: <14937.c214578668@nixpkgs.nixlore.dev>
In-Reply-To: <14937@nixpkgs.nixlore.dev>
References: <14937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14937#issuecomment-214578668
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the behavior of adding them all to `propagatedUserEnvPkgs` predates the multiple-outputs split. I think it should be fine to remove that, as long as they all still go into `propagatedBuildInputs`. I will check and get back to you.
