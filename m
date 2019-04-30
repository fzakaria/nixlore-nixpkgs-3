From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Tue, 30 Apr 2019 12:31:01 +0000
Message-ID: <60417.c487932926@nixpkgs.nixlore.dev>
In-Reply-To: <60417@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#issuecomment-487932926
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 30 Apr 2019 00:43:33 -0700, Patrick Winter <notifications@github.com> wrote:
> I am somewhat confused. In goBuildModule the copying of the compiled go binaries happens in the installPhase. So I would assume that the binaries are accessible in the postFixup phase. The $out directory however remains empty...
>

I found removing the line `subPackages = [ "." ];` fixed things,
and otherwise no binary was installed.  Hope this helps.
