From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Fri, 26 Aug 2016 05:49:07 +0000
Message-ID: <17879.c242636214@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-242636214
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shados Please post any expressions you may have build.
For the client, i just grab the binary (do you build it?):
`wget https://sourceforge.net/projects/guacamole/files/current/binary/guacamole-0.9.9.war/download\?use_mirror\=heanet -O guacamole-0.9.9.war`

I've not made a service yet. You've hit on the issue, the tomcat setup is more convoluted, especially with DB authentication and the properties/user-mappings.

@Shados: this works for the server (depends on #17936) (note removing a warning due to a deprecated function in [glibc](http://man7.org/linux/man-pages/man3/readdir_r.3.html)).

```
{stdenv, fetchFromGitHub, autoreconfHook, cairo, libjpeg_turbo, libpng, libossp_uuid
,freerdp, pango, libssh2, libvncserver, libpulseaudio ,openssl, libvorbis, libwebp, pkgconfig, perl, libtelnet,
makeWrapper}:

stdenv.mkDerivation rec {
  name = "guacamole-${version}";
  version = "0.9.9";

  src = fetchFromGitHub {
      owner = "apache";
      repo = "incubator-guacamole-server";
      rev = "6c0862e82da8ee737ee655c7815b1851de6d0488";
      sha256 = "1wzlg06yzr3lbxdjjj9rkhdv6g6nr62sdmkklq5f99fj1jclgvic";
  };
  buildInputs = with stdenv; [ autoreconfHook pkgconfig cairo libpng libjpeg_turbo libossp_uuid freerdp pango libssh2 libvncserver libpulseaudio openssl libvorbis libwebp libtelnet perl makeWrapper];
  # propogatedBuildInputs = with stdenv; [ autoreconfHook pkgconfig cairo libpng libjpeg_turbo libossp_uuid freerdp pango libssh2 libvncserver libpulseaudio openssl libvorbis libwebp inetutils];
  patchPhase = ''
    substituteInPlace ./src/protocols/rdp/keymaps/generate.pl --replace /usr/bin/perl "${perl}/bin/perl"
    substituteInPlace ./src/protocols/rdp/Makefile.am --replace "-Werror -Wall" "-Wall"
  '';
  postInstall = ''
    echo "Wrap"
    wrapProgram $out/sbin/guacd --prefix LD_LIBRARY_PATH ":" $out/lib
    '';

  meta = with stdenv.lib; {
    description = "Clientless remote desktop gateway";
    homepage = "https://guacamole.incubator.apache.org/";
    maintainers = [ stdenv.lib.maintainers.tomberek ];
    license = licenses.cc-by-40;
    platforms = platforms.linux;
  };
}
```
