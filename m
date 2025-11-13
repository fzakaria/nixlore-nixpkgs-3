From: "Bobini1" <Bobini1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] KSystemLog crashes when launched from menu
Date: Thu, 13 Nov 2025 17:05:28 +0000
Message-ID: <80711.c3528813433@nixpkgs.nixlore.dev>
In-Reply-To: <80711@nixpkgs.nixlore.dev>
References: <80711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80711#issuecomment-3528813433
X-GitHub-Login: Bobini1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE only looks for kdesu when `X-KDE-SubstituteUID` flag is set to `true`.

The program still works when it set to `false` (although it has less logs if launched as a normal user). I'd suggest patching the desktop file if we can't get kdesu fixed.
