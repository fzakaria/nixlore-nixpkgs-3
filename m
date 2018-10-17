From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Verify doc examples
Date: Wed, 17 Oct 2018 05:55:08 +0000
Message-ID: <48497.rc225787984@nixpkgs.nixlore.dev>
In-Reply-To: <48497.patch.26ac0b8120a1@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev> <48497.patch.26ac0b8120a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497#discussion_r225787984
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/library/test.py b/doc/functions/library/test.py
> @@ -0,0 +1,124 @@
> [...]
> +                    help='an example ID to test')
> +
> +args = parser.parse_args()
> +
> +doc_root = os.path.dirname(os.path.realpath(__file__))
> +all_doc_files = glob.glob("{}/*.xml".format(doc_root))
> +
> +all_docs = [ET.parse(filename) for filename in all_doc_files]

generator expression
