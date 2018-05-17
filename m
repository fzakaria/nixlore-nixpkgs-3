From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Thu, 17 May 2018 01:47:28 +0000
Message-ID: <39482.c389718576@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-389718576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the problem.
`gulp-4.0` is pulling `readable-stream` which is pulling the wrong version of `process-nextick-args` for some weird reason.
