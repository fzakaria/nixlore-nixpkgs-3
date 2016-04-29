From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does Qt 5 setup hook add all Qt modules to propagated user env packages?
Date: Fri, 29 Apr 2016 20:46:43 +0000
Message-ID: <14937.c215877400@nixpkgs.nixlore.dev>
In-Reply-To: <14937@nixpkgs.nixlore.dev>
References: <14937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14937#issuecomment-215877400
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation, we really do need to keep the `propagatedUserEnvPkgs` there. Many Qt components have dependencies they can only find at runtime. This is unfortunate, but it's the best I can do right now.
