From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Sat, 25 Apr 2015 09:39:36 +0000
Message-ID: <7357.c96169196@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-96169196
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat absolutely it's not better to use propagatedBuildInputs, because they are NOT propagatedBuildInputs. That trousers is needing libssl privately, and must not be propagated. It's just their .la file is broken, and that also breaks other builds.

So please, don't use propagatedBuildInputs when it's wrong.
