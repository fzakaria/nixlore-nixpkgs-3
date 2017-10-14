From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd batch command broken
Date: Sat, 14 Oct 2017 20:00:57 +0000
Message-ID: <12392.c336663109@nixpkgs.nixlore.dev>
In-Reply-To: <12392@nixpkgs.nixlore.dev>
References: <12392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12392#issuecomment-336663109
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, I think I messed up a bit when testing. Now I don't think removing "exec " fixed anything. I think the effective UID is dropped when kernel sees that "batch" (the final one) starts with a shebang. Anyway, we can fix that by ensuring that we invoke the setuid at variant. I'll prepare a patch.
