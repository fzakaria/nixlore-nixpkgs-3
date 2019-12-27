From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default integer size in Fortran
Date: Fri, 27 Dec 2019 17:51:28 +0000
Message-ID: <35208.c569315746@nixpkgs.nixlore.dev>
In-Reply-To: <35208@nixpkgs.nixlore.dev>
References: <35208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35208#issuecomment-569315746
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I almost forgot about this issue but the problem still exists. However, I don't know yet what the best solution could be. A setup hook is one possibility. Another possibility is a library function that tests for compatibility and throws an error in case the test fails.

Also to consider here: not every Fortran code can be compiled with int64 (e.g. MPI is always int32, scalapack does not work with int64)
