From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow: undefined symbols in python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so
Date: Thu, 12 Mar 2020 05:21:43 +0000
Message-ID: <77626.c598012183@nixpkgs.nixlore.dev>
In-Reply-To: <77626@nixpkgs.nixlore.dev>
References: <77626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77626#issuecomment-598012183
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> I have taken the latest changes, but still facing this issue. Any idea, if i am missing anything here
>
> ```
>   File "test.py", line 35, in <module>
>     test.train_head(training_set=dataset_train, validation_set=dataset_val, epochs=1)
>   File "/tests/toy/model.py", line 86, in train_head
>     layers="heads",
>   File "/nix/store/dh2n0fv0yfkl0r9wn7yivgvwa8sz5p58-python3.7-mask-rcnn-2.1/lib/python3.7/site-packages/mrcnn/model.py", line 2341, in train
>     histogram_freq=0, write_graph=True, write_images=False),
>   File "/nix/store/n8098wmhhhqmd7pwxnzjd3kplbddrwnc-python3.7-Keras-2.3.1/lib/python3.7/site-packages/keras/callbacks/tensorboard_v1.py", line 96, in __init__
>     from tensorflow.contrib.tensorboard.plugins import projector
>   File "<frozen importlib._bootstrap>", line 983, in _find_and_load
>   File "<frozen importlib._bootstrap>", line 959, in _find_and_load_unlocked
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow/__init__.py", line 50, in __getattr__
>     module = self._load()
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow/__init__.py", line 44, in _load
>     module = _importlib.import_module(self.__name__)
>   File "/nix/store/n8nviwmllwqv0fjsar8v8k8gjap1vhcw-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/__init__.py", line 90, in <module>
>     from tensorflow.contrib import tensor_forest
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/__init__.py", line 21, in <module>
>     from tensorflow.contrib.tensor_forest.client import *
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/__init__.py", line 21, in <module>
>     from tensorflow.contrib.tensor_forest.client import *
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/client/__init__.py", line 22, in <module>
>     from tensorflow.contrib.tensor_forest.client import random_forest
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/client/random_forest.py", line 27, in <module>
>     from tensorflow.contrib.tensor_forest.python import tensor_forest
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/__init__.py", line 21, in <module>
>     from tensorflow.contrib.tensor_forest.python import tensor_forest
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/tensor_forest.py", line 30, in <module>
>     from tensorflow.contrib.tensor_forest.python.ops import model_ops
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/model_ops.py", line 42, in <module>
>     resource_loader.get_path_to_datafile("_model_ops.so"))
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/util/loader.py", line 56, in load_op_library
>     ret = load_library.load_op_library(path)
>   File "/nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/python/framework/load_library.py", line 61, in load_op_library
>     lib_handle = py_tf.TF_LoadLibrary(library_filename)
> tensorflow.python.framework.errors_impl.NotFoundError: /nix/store/wrzrbvkvcql09fml884ar9zyxf1bwy78-python3.7-tensorflow-gpu-1.15.1/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so: undefined symbol: _ZNK10tensorflow12tensorforest20DecisionTreeResource12TraverseTreeERKSt10unique_ptrINS0_13TensorDataSetESt14default_deleteIS3_EEiPiPNS0_8TreePathE
> ```
It was mistake at my end. Fix works as described above.
