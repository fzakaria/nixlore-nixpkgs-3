From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet: rewrite wrapper to not depend on PATH
Date: Tue, 05 Jan 2016 01:04:49 +0000
Message-ID: <12107.c168859290@nixpkgs.nixlore.dev>
In-Reply-To: <12107@nixpkgs.nixlore.dev>
References: <12107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12107#issuecomment-168859290
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems broken with this commit. After installation running `freenet` fails due to `freenet_jars` not being substituted in the freenet script. It looks like this should be `freenet` inside `freenetWrapper`, not `freenet-jars`. If I replace that, reinstall, then it runs and works fine.
