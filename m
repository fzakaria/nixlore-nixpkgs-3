From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: init at 1.0.1
Date: Fri, 29 Mar 2019 15:03:04 +0000
Message-ID: <58422.c478030887@nixpkgs.nixlore.dev>
In-Reply-To: <58422@nixpkgs.nixlore.dev>
References: <58422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58422#issuecomment-478030887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, as @grahamc explained to me on IRC, the evaluation failure comes from the fact that you're using an alias `docbook_xml_xslt` in your code, but we'd like to not have any aliases in nixpkgs code directly (they are only provided for backwards compatibility), so you just need to replace that with the non-alias `docbook_xsl`
