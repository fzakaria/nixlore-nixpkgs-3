From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Verify doc examples
Date: Wed, 17 Oct 2018 13:43:46 +0000
Message-ID: <48497.rc225933995@nixpkgs.nixlore.dev>
In-Reply-To: <48497.rc225788009@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev> <48497.rc225788009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497#discussion_r225933995
X-GitHub-Login: shlevy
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

... But should it be? seems like we drop a singleton list here? OK agreed with @FRidh then
