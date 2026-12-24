From: "CactiChameleon9" <CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: 0.8.1 -> 0.9.1
Date: Thu, 24 Dec 2026 09:36:00 +0000
Message-ID: <504658.c8028375095@nixpkgs.nixlore.dev>
In-Reply-To: <504658@nixpkgs.nixlore.dev>
References: <504658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504658#issuecomment-8028375095
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I can make a new issue for this... but just wanted to first check if this was working at the time of packaging?

Seems like the current version of pypdf doesn't support the methods that pdfposter is trying to use:
```
pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.
```
