From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Mon, 26 Dec 2016 23:52:30 +0000
Message-ID: <21416.c269249919@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269249919
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I fixed the libprotobuf+python problems by statically linking libprotobuf:

```
    substituteInPlace 3rdparty/stout/Makefile.am \
      --replace "-lprotobuf" \
                "${pythonProtobuf.protobuf.lib}/lib/libprotobuf.a"

    substituteInPlace src/python/native_common/ext_modules.py.in \
      --replace "-lprotobuf" \
                "${pythonProtobuf.protobuf.lib}/lib/libprotobuf.a"

    substituteInPlace src/Makefile.am \
      --replace "-lprotobuf" \
                "${pythonProtobuf.protobuf.lib}/lib/libprotobuf.a"
```

I'm running one more build to sanity check. **However, I'm pretty sure that the package is now in a state that I feel comfortable asking for testing.** So for anyone following this PR, please do try it out and let me know if you run into any issues. In the meantime, I'm going to try to write some tests.
