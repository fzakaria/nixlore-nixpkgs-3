From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django project error
Date: Fri, 06 Mar 2015 16:48:09 +0000
Message-ID: <3134.c77591742@nixpkgs.nixlore.dev>
In-Reply-To: <3134@nixpkgs.nixlore.dev>
References: <3134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3134#issuecomment-77591742
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered this problem myself (The import error).

I couldn't find any information regarding this problem so I read the source to try to understand how python packages are produced on NixOS.

I have now a rudimentary understanding of how it works and how to fix it. So I thought I would document my findings in case someone else encounters the same problem.

Note that I am still new to NixOS, so this is just how I solved it. It seems to work fine, but I could be wrong in my conclusions.

## The fix

In case you just want to fix the problem and don't care why this happens:  

```
$ django-admin.py startproject myproject
$ cd myproject
$ mv .manage.py-wrapped manage.py
```

Then open manage.py in your texteditor and paste this in (note the project name I used with django-admin.py):

```
import os
import sys

if __name__ == "__main__":
    os.environ.setdefault("DJANGO_SETTINGS_MODULE", "myproject.settings")

    from django.core.management import execute_from_command_line

    execute_from_command_line(sys.argv)
```

Then you can use manage.py like you normally would:

```
$ python manage.py runserver
Validating models...

0 errors found
March 06, 2015 - 16:26:30
Django version 1.6.6, using settings 'staircase.settings'
Starting development server at http://127.0.0.1:8000/
Quit the server with CONTROL-C.
```

This way the `manage.py` is not specific to your install and you can commit it to your source tree.

## The reason behind it

After looking into how python packages are packaged I found out that most packages are packaged with [the generic packager.](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules/generic) 

The generic packager wraps all binaries as bash scripts that exports environment variables (such as PYTHONPATH and PATH). It does this to all files in the build dir that [has the +x flag set](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/wrap.sh#L18).

When you run `django-admin.py startproject myproject` the `{{ project_name }}` on the line `os.environ.setdefault("DJANGO_SETTINGS_MODULE", "{{ project_name }}.settings")` is supposed to be replaced by the project name you supplied. 

However since `manage.py` has the `+x` flag set it gets wrapped by the generic packager. This makes `manage.py` become a bash script with environment exports that executes the original file that is now named `.manage.py-wrapped`. 

So when `django-admin.py` tries to replace `{{ project_name }}` it doesn't find it since it's now situated in another file.

It seems that `manage.py` doesn't need to be wrapped since using it like you normally would works.
