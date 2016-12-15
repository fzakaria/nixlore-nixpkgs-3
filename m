From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Thu, 15 Dec 2016 10:06:49 +0000
Message-ID: <16406.c267289349@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-267289349
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens "progress" is the tool that reports the progress of cp, mv, etc. It greps /proc for those command names, and it fails to find the cp/mv/... processes since this change. Now I have to grep the PID myself and pass it to "progress".
