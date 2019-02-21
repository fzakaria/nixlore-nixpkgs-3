From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql 11.1 -> 11.2 changes storage dir, breaks applications
Date: Thu, 21 Feb 2019 09:47:25 +0000
Message-ID: <56134.c465932990@nixpkgs.nixlore.dev>
In-Reply-To: <56134@nixpkgs.nixlore.dev>
References: <56134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56134#issuecomment-465932990
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for report. PG changed it's version schema since v10. Previously v9.6.1 and 9.6.2 were considered compatible, but 9.5 and 9.6 - not compatible. Now 11.1 and 11.2 are considered compatible, but 10 and 11 - are not.

In case they really have introduced a breaking change, it should be reported upstream. We can add old PG as workaround. Can you describe what exactly was broken (test case)?
