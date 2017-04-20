From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Thu, 20 Apr 2017 21:00:20 +0000
Message-ID: <24986.c295910831@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-295910831
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i've tested building and it seems to work until an issue with it being unable to find symlinked files, I think it's possibly related to [issue 1232](https://github.com/NixOS/nix/issues/1232). 

> error: [Errno 2] No such file or directory: 'Onboard/pypredict/attic/test-client.py'

It occurs in the [setup.py](http://bazaar.launchpad.net/~onboard/onboard/trunk/view/head:/setup.py), in this code:

``` python
def symlink_extension_libraries(setup_command):
    """
    Link the extensions back to the project directory
    so Onboard can be run from source as usual, without --inplace.
    Remove this at any time if there is a better way.
    """
    if setup_command in ["build", "build_ext"]:
        for path, pattern in libs_to_symlink:
            files = glob.glob(join(build_root, path, pattern))
            for file in files:
                dstfile = join(path, split(file)[1])
                print("symlinking {} to {}".format(file, dstfile))

                try: os.unlink(dstfile)
                except OSError: pass
                os.symlink(file, dstfile)

# Make xgettext extract translatable strings from _format() calls too.
var = "XGETTEXT_ARGS"
os.environ[var] = os.environ.get(var, "") + " --keyword=_format"

# scan for translatable layout strings in layouts
# disabled until know how to make it work.
# layoutstring.px has those string manually added now.
if 0:
    if "build_i18n" in sys.argv:
        args = ["./tools/gen_i18n_strings",
                "-o./data/layoutstrings_generated.py"]
        print("Running '{}'".format(" ".join(args)))
        subprocess.check_call(args)

clean_before_build(setup_command)

```
Any advice?
