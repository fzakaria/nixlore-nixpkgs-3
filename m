From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 11 Aug 2017 04:53:45 +0000
Message-ID: <27672.c321731771@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-321731771
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the names of the wrapped tools being after the platform triplet is fine, I just don't understand the need for the `@infixSalt@` environment variables. Doesn't it just add possibilities for getting things mixed up if you happen to be cross compiling to something that is different from the native platform but maps to the same platform triplet? (E.g. ARM with some different FPU/ABI configurations or maybe baremetal stuff like http://wiki.osdev.org/Why_do_I_need_a_Cross_Compiler%3F someone was asking on IRC)
