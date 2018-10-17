From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Verify doc examples
Date: Wed, 17 Oct 2018 05:54:20 +0000
Message-ID: <48497.rc225787864@nixpkgs.nixlore.dev>
In-Reply-To: <48497.patch.26ac0b8120a1@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev> <48497.patch.26ac0b8120a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497#discussion_r225787864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/library/test.py b/doc/functions/library/test.py
> @@ -0,0 +1,124 @@
> [...]
> +        if expect is None:
> +            debug('Skipping example {}: no <programlisting role="output">'.format(xml_id))
> +            continue
> +
> +        yield { "id": xml_id, "code": code.text, "expect": expect.text }
> +
> +
> +parser = argparse.ArgumentParser(description='Execute doc tests for the Nixpkgs manual..')

put the following code in a function, e.g. `main()` and add `if __name __ = "__main__": main()
