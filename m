From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual/options-to-docbook: remove string escaping
Date: Mon, 05 Feb 2018 13:41:40 +0000
Message-ID: <34469.c363087560@nixpkgs.nixlore.dev>
In-Reply-To: <34469@nixpkgs.nixlore.dev>
References: <34469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34469#issuecomment-363087560
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems wrong to me. In general, special characters like `\`, `"` and `${` must be escaped when rendering strings. Otherwise a string like `"\""` will be rendered as `"""`.

The real issue here is that the contents of `defaultText` should not be escaped. Unfortunately, it looks like `optionAttrSetToDocList'` doesn't allow distinguishing between `default` and `defaultText`.
