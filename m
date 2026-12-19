From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Sat, 19 Dec 2026 23:33:45 +0000
Message-ID: <604849.c7876743927@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849#issuecomment-7876743927
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219233345.niGvZ9hmqIGWpjhRxqGK68WytVSSpmY10zl2so3FkIM@z>

Oh well i was thinking about getting `4c6b06` and `e58d1a` fetchpatch'ed.
```
python3.14-shiny> Error while loading plugin "pytest11".
python3.14-shiny> shiny/__init__.py:16: in <module>
python3.14-shiny>     from . import render
python3.14-shiny> shiny/render/__init__.py:17: in <module>
python3.14-shiny>     from ._data_frame import (
python3.14-shiny> shiny/render/_data_frame.py:11: in <module>
python3.14-shiny>     from .. import otel, reactive, ui
python3.14-shiny> shiny/ui/__init__.py:74: in <module>
python3.14-shiny>     from ._chat import Chat, chat_ui
python3.14-shiny> shiny/ui/_chat.py:1: in <module>
python3.14-shiny>     from shinychat import Chat, chat_ui
python3.14-shiny> /nix/store/jgl8qx99msan9llnx937c6lywqslffm2-python3.14-shinychat-0.3.0/lib/python3.14/site-packages/shinychat/__init__.py:1: in <module>
python3.14-shiny>     from ._chat import Chat, chat_ui
python3.14-shiny> /nix/store/jgl8qx99msan9llnx937c6lywqslffm2-python3.14-shinychat-0.3.0/lib/python3.14/site-packages/shinychat/_chat.py:34: in <module>
python3.14-shiny>     from ._chat_normalize import message_content, message_content_chunk
python3.14-shiny> /nix/store/jgl8qx99msan9llnx937c6lywqslffm2-python3.14-shinychat-0.3.0/lib/python3.14/site-packages/shinychat/_chat_normalize.py:296: in <module>
python3.14-shiny>     from google.generativeai.types.generation_types import (
python3.14-shiny> /nix/store/wi8z5rsvkx3jm8hyavlrvcxc3gb10shc-python3.14-google-generativeai-0.8.6/lib/python3.14/site-packages/google/generativeai/__init__.py:83: in <module>
python3.14-shiny>     warnings.warn(
python3.14-shiny> E   FutureWarning:
python3.14-shiny> E
python3.14-shiny> E   All support for the `google.generativeai` package has ended. It will no longer be receiving
python3.14-shiny> E   updates or bug fixes. Please switch to the `google.genai` package as soon as possible.
python3.14-shiny> E   See README for more details:
python3.14-shiny> E
python3.14-shiny> E   https://github.com/google-gemini/deprecated-generative-ai-python/blob/main/README.md
```
