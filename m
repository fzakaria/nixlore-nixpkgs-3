From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Thu, 01 Oct 2026 18:26:28 +0000
Message-ID: <83433.c5937849792@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-5937849792
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Yeah, that's a great point. I think the issue is that "free" is often conflated GPL-compatible and we don't really have a great way to distinguish between licenses that are in the same spirit as the GPL but incompatible, vs proprietary software. I think it might be worth it to be more precise in how we identity licenses.

Specifically it seems like there are two dimensions to care about:

Input/source restrictions:
- Closed source
- GPL-incompatible open-code not in the "spirit" of free software (might have a "paid-only" tier that offers more features outside of just dedicated support)
- Permissive open source
- Copyleft GPL-like licenses
- Strict GPL-incompatible licenses that extend the definition of a "derived work" to be able to fully reproduce service stacks (SSPL-like licenses)

Output/binary restrictions:
- "License key" required
- Free for personal use
- Free for non-commercial use
- Freely redistributiable with no restrictions (potentially closed-source)
