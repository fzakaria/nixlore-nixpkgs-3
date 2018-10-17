From: "graham-at-target" <graham-at-target@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Verify doc examples
Date: Wed, 17 Oct 2018 13:54:24 +0000
Message-ID: <48497.rc225938501@nixpkgs.nixlore.dev>
In-Reply-To: <48497.rc225788009@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev> <48497.rc225788009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497#discussion_r225938501
X-GitHub-Login: graham-at-target
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/library/test.py b/doc/functions/library/test.py
> @@ -0,0 +1,124 @@
> [...]
> +
> +doc_root = os.path.dirname(os.path.realpath(__file__))
> +all_doc_files = glob.glob("{}/*.xml".format(doc_root))
> +
> +all_docs = [ET.parse(filename) for filename in all_doc_files]
> +all_examples = itertools.chain(*[find_examples(doc) for doc in all_docs])
> +
> +if len(args.ids) > 1:

+1 this is a relic of when I didn't have proper argument parsing 😁 good catch.
