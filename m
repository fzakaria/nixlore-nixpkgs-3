From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSLHandshakeException with openjdk10
Date: Tue, 12 Feb 2019 03:22:37 +0000
Message-ID: <55544.c462600229@nixpkgs.nixlore.dev>
In-Reply-To: <55544@nixpkgs.nixlore.dev>
References: <55544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55544#issuecomment-462600229
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a small program and I'm getting the same results.

```
import java.net.URL;
import java.net.URLConnection;
import java.io.IOException; 
import java.io.InputStream; 
import java.io.OutputStream;
import java.io.ByteArrayOutputStream;

public class Connect {
        public static void main(String... args) throws IOException {
                URLConnection connection = new URL("https://jcenter.bintray.com/org/greenrobot/eventbus/3.1.1/eventbus-3.1.1.pom").openConnection();
                connection.connect();
                InputStream in = connection.getInputStream();
                ByteArrayOutputStream out = new ByteArrayOutputStream();
                in.transferTo(out);
                System.out.println(out.toString());
        }
}
```

With debug logging I get

```
%% Invalidated:  [Session-3, TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256]
main, SEND TLSv1.2 ALERT:  fatal, description = certificate_unknown
main, WRITE: TLSv1.2 Alert, length = 2
main, called closeSocket()
main, handling exception: javax.net.ssl.SSLHandshakeException: sun.security.validator.ValidatorException: PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target
```

Could this have something to do with openjdk10 being superseded by openjdk11?
