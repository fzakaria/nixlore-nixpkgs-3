From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set shells as default whenever enabled
Date: Sat, 25 Jan 2014 18:18:10 +0000
Message-ID: <1576.c33295684@nixpkgs.nixlore.dev>
In-Reply-To: <1576@nixpkgs.nixlore.dev>
References: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576#issuecomment-33295684
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add, that if my solution doesn't meet with your approval, it would also work to unconditionally generate the shell initialization files (`/etc/profile` etc.) even if `programs.<shell>.enable` isn't set. The files are small, it wouldn't do much harm to keep them around even if the respective shell isn't installed. Then shells could even be installed in user profiles and still work correctly.
